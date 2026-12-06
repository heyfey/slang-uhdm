typedef logic [3:0] T;
module dut #(parameter int P = 1) (input logic [3:0] i, output logic [3:0] o);
  if (P > 0) begin : g
    T w;
    assign o = i;
  end
endmodule
module top(input logic [3:0] i, output logic [3:0] o, output logic [3:0] o2);
  dut #(.P(1)) u1(.i(i), .o(o));
  dut #(.P(2)) u2(.i(i), .o(o2));
endmodule
