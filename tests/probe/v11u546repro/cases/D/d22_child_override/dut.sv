package pkg;
  parameter logic [3:0] P = 4'b1010;
endpackage
module child #(parameter int N = 1)(output wire [3:0] o);
  function automatic logic [3:0] inv(input logic [3:0] v); return ~v + N[3:0]; endfunction
  assign o = inv(pkg::P);
endmodule
module dut(output wire [3:0] o1, output wire [3:0] o2);
  child #(1) c1(o1);
  child #(2) c2(o2);
endmodule
