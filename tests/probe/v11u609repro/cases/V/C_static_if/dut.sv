package p;
  class c;
    logic [2:0] e;
    static logic [2:0] se;
    static function logic [2:0] f(input logic [7:0] v);
      logic [2:0] r;
      logic [2:0] q;
      r = 3'b0;
      begin
        q[0] = v[1];
        if (q != '0) r = 3'b1;
      end
      return r;
    endfunction
  endclass
endpackage
module dut(input logic [7:0] d, output logic [2:0] o);
  import p::*;
  c h;
  initial begin h = new(); o = h.f(d); end
endmodule
