`define LD localparam int X = 1; localparam int I = 2;
module top(output logic [7:0] o);
  task automatic t(output int r);
    localparam int X = 1; localparam int I = 2;
    r = X + I;
  endtask
  assign o = 8'd0;
endmodule
