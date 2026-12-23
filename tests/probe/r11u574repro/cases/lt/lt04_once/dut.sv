module dut(input logic [3:0] a, b, output logic [3:0] f);
  let add(x, y) = x + y;
  assign f = add(a, b);
endmodule
