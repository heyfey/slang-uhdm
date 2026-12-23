module dut #(parameter bit P = 1'b1, parameter type T = logic [3:0]) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
module top(input logic [3:0] i, output logic [3:0] o);
  dut #(.T(logic [7:0])) u(.i(i), .o(o));
endmodule
