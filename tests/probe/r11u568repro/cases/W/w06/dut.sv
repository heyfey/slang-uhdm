module leaf #(parameter logic [7:0] T [1:0] = '{8'h0, 8'h0}) (input logic [7:0] a, output logic [1:0] m);
  for (genvar i = 0; i < 2; i++) begin : g
    assign m[i] = a ==? T[i];
  end
endmodule
module dut (input logic [7:0] a, output logic [1:0] m);
  leaf #(.T({{4'bxx01, 4'bx1x0}, {4'b1x0x, 4'b0000}})) u (.a(a), .m(m));
endmodule
