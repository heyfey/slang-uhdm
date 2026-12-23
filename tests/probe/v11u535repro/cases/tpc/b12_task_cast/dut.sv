module sub #(parameter type T = logic [4:0]) (input logic [31:0] a, output T y);
  task automatic t(input logic [31:0] v, output T o);
    o = T'(v);
  endtask
  always_comb t(a, y);
endmodule
module dut(input logic [31:0] a, output logic [4:0] y0, output logic [9:0] y1);
  sub u0(.a(a), .y(y0));
  sub #(.T(logic [9:0])) u1(.a(a), .y(y1));
endmodule
