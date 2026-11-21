module child #(parameter W = 1) (input logic [7:0] i, output logic [7:0] o);
  assign o = i + W;
endmodule
module top(output logic [7:0] o);
  localparam A = 6, B = 5;
  child #(.W(A ^ B)) c(.i(A ^ B), .o(o));
endmodule
