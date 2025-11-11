
`timescale 1ns/1ps
module axi_pwm_tb;

    reg aclk;
    reg aresetn;

    reg  [3:0] awaddr;
    reg        awvalid;
    wire       awready;

    reg  [7:0] wdata;
    reg        wvalid;
    wire       wready;

    wire [1:0] bresp;
    wire       bvalid;
    reg        bready;

    reg  [3:0] araddr;
    reg        arvalid;
    wire       arready;

    wire [7:0] rdata;
    wire [1:0] rresp;
    wire       rvalid;
    reg        rready;

    wire [7:0] pwm;

    axi_pwm dut (
        .aclk(aclk),
        .aresetn(aresetn),
        .awaddr(awaddr),
        .awvalid(awvalid),
        .awready(awready),
        .wdata(wdata),
        .wvalid(wvalid),
        .wready(wready),
        .bresp(bresp),
        .bvalid(bvalid),
        .bready(bready),
        .araddr(araddr),
        .arvalid(arvalid),
        .arready(arready),
        .rdata(rdata),
        .rresp(rresp),
        .rvalid(rvalid),
        .rready(rready),
        .pwm(pwm)
    );

    initial begin
        aclk = 0;
        forever #5 aclk = ~aclk;
    end

    
    initial begin
        aresetn = 0;
        #100;
        aresetn = 1;
    end

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, axi_pwm_tb);
    end

    
    task axi_write(input [3:0] addr, input [7:0] data);
    begin
        @(posedge aclk);
        awaddr <= addr;
        awvalid <= 1;
        wdata <= data;
        wvalid <= 1;
        bready <= 1;
        wait (bvalid == 1);
        @(posedge aclk);
        awvalid <= 0;
        wvalid  <= 0;
        bready <= 0;
        @(posedge aclk);
    end
    endtask

    task axi_read(input [3:0] addr, output [7:0] data_out);
    begin
        @(posedge aclk);
        araddr <= addr;
        arvalid <= 1;
        rready <= 1;
        wait (rvalid == 1);
        @(posedge aclk);
        data_out = rdata;
        arvalid <= 0;
        rready <= 0;
        @(posedge aclk);
    end
    endtask

    reg [7:0] val;
    integer j;
    initial begin
        awaddr=0; awvalid=0; wdata=0; wvalid=0; bready=0;
        araddr=0; arvalid=0; rready=0;

        wait (aresetn == 1);

        $display("[%0t] Starting test", $time);
        axi_write(4'h0, 8'd128); 
        axi_write(4'h1, 8'd64); 

        axi_read(4'h0, val);
        if (val !== 8'd128) $display("ERROR: readback mismatch ch0: expected 128 got %0d", val);
        else $display("OK: ch0 readback = %0d", val);

        axi_read(4'h1, val);
        if (val !== 8'd64) $display("ERROR: readback mismatch ch1: expected 64 got %0d", val);
        else $display("OK: ch1 readback = %0d", val);

        axi_write(4'h8, 8'b00000011);

        #2000;


        $display("PWM outputs sample at time %0t: pwm = %b", $time, pwm);

       
        axi_write(4'h8, 8'b00000001); 
        axi_write(4'h1, 8'd200); 

        #500;
        $display("Final pwm sample: pwm = %b", pwm);

        $display("[%0t] Test finished", $time);
        $finish;
    end

endmodule
