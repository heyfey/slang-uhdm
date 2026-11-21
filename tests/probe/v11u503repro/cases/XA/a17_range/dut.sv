module top(output logic [7:0] o);
  localparam A = 6, B = 3;
  logic [(A ^ B):0] w;
  assign w = '1;
  assign o = w;
endmodule
