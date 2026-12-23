interface bus #(parameter type T = logic [7:0]);
  logic [31:0] raw;
  function automatic T get(); return T'(raw); endfunction
  modport mp(input raw, import get);
endinterface
module cons(bus.mp b, output logic [7:0] y);
  assign y = b.get();
endmodule
module dut(input logic [31:0] a, output logic [7:0] y0);
  bus b();
  assign b.raw = a;
  cons c(.b(b), .y(y0));
endmodule
