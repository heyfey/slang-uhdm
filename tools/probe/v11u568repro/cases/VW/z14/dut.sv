module leaf #(parameter logic [7:0] T [1:0] = {{4'bx, 4'bz1}, {4'b1, 4'bz}}) (input logic [7:0] a, output logic [1:0] m);
  for (genvar i = 0; i < 2; i++) begin : g
    assign m[i] = a ==? T[i];
  end
endmodule
module dut (input logic [7:0] a, output logic [1:0] m);
  leaf u (.a(a), .m(m));
endmodule
