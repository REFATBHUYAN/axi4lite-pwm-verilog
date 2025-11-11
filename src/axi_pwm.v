
`timescale 1ns/1ps

module axi_pwm (
    
    input  wire        aclk,
    input  wire        aresetn,

    
    input  wire [3:0]  awaddr,
    input  wire        awvalid,
    output reg         awready,

    
    input  wire [7:0]  wdata,
    input  wire        wvalid,
    output reg         wready,

    
    output reg [1:0]   bresp,
    output reg         bvalid,
    input  wire        bready,

    
    input  wire [3:0]  araddr,
    input  wire        arvalid,
    output reg         arready,

    
    output reg [7:0]   rdata,
    output reg [1:0]   rresp,
    output reg         rvalid,
    input  wire        rready,

    
    output reg [7:0]   pwm 
);

    
    reg [7:0] duty [0:7];
    reg [7:0] pwm_enable; 
    
    wire write_accept = awvalid && wvalid;

    
    wire read_accept = arvalid;

    integer i;
    
    always @(posedge aclk) begin
        if (!aresetn) begin
            awready <= 0;
            wready  <= 0;
            bvalid  <= 0;
            arready <= 0;
            rvalid  <= 0;
            bresp   <= 2'b00;
            rresp   <= 2'b00;
            rdata   <= 8'h00;
            pwm_enable <= 8'h00;
            for (i=0; i<8; i=i+1) duty[i] <= 8'h00;
            pwm <= 8'h00;
        end else begin
            
            if (write_accept) begin
                awready <= 1'b1;
                wready  <= 1'b1;
                
                case (awaddr)
                    4'h0: duty[0] <= wdata;
                    4'h1: duty[1] <= wdata;
                    4'h2: duty[2] <= wdata;
                    4'h3: duty[3] <= wdata;
                    4'h4: duty[4] <= wdata;
                    4'h5: duty[5] <= wdata;
                    4'h6: duty[6] <= wdata;
                    4'h7: duty[7] <= wdata;
                    4'h8: pwm_enable <= wdata;
                    default: ;
                endcase

                
                bresp  <= 2'b00; 
                bvalid <= 1'b1;
            end else if (bvalid && bready) begin
                
                bvalid <= 1'b0;
                awready <= 1'b0;
                wready <= 1'b0;
            end else begin
                awready <= 1'b0;
                wready <= 1'b0;
            end

            
            if (read_accept) begin
                arready <= 1'b1;
                case (araddr)
                    4'h0: rdata <= duty[0];
                    4'h1: rdata <= duty[1];
                    4'h2: rdata <= duty[2];
                    4'h3: rdata <= duty[3];
                    4'h4: rdata <= duty[4];
                    4'h5: rdata <= duty[5];
                    4'h6: rdata <= duty[6];
                    4'h7: rdata <= duty[7];
                    4'h8: rdata <= pwm_enable;
                    default: rdata <= 8'h00;
                endcase
                rresp  <= 2'b00;
                rvalid <= 1'b1;
            end else if (rvalid && rready) begin
                rvalid <= 1'b0;
                arready <= 1'b0;
            end else begin
                arready <= 1'b0;
            end

        end
    end 

    
    reg [7:0] pwm_counter;
    always @(posedge aclk) begin
        if (!aresetn) begin
            pwm_counter <= 8'h00;
        end else begin
            pwm_counter <= pwm_counter + 8'h01;
            for (i=0; i<8; i=i+1) begin
                pwm[i] <= (pwm_enable[i] && (pwm_counter < duty[i])) ? 1'b1 : 1'b0;
            end
        end
    end

endmodule
