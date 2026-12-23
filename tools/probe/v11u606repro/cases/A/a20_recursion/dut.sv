package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    if (x == 0) f = '{a: x, b: y};
    else begin
      f = f(x - 1, y);
      f = '{a: f.a + 1, b: f.b};
    end
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
