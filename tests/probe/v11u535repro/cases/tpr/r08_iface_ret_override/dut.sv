interface bus #(parameter type T = logic [7:0]);
  logic [31:0] raw;
  function automatic T get(); return raw; endfunction
endinterface
module dut(input logic [31:0] a, output logic [7:0] y0, output logic [19:0] y1);
  bus b0();
  bus #(.T(logic [19:0])) b1();
  assign b0.raw = a;
  assign b1.raw = a;
  assign y0 = b0.get();
  assign y1 = b1.get();
endmodule
