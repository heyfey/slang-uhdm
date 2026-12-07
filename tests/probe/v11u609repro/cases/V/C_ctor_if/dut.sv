package p;
  class c;
    logic [2:0] r;
    function new(input logic [7:0] v);
      logic [2:0] e;
      r = 3'b0;
      begin
        e[0] = v[1];
        if (e != '0) r = 3'b1;
      end
    endfunction
  endclass
endpackage
module dut(input logic [7:0] d, output logic [2:0] o);
  import p::*;
  c h;
  initial begin h = new(d); o = h.r; end
endmodule
