module top(output logic o);
  localparam logic [3:0] A = 4'b1011;
  assign o = ^A;
endmodule
