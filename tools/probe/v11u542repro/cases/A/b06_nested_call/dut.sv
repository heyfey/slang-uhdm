package p;
  typedef struct packed { bit u; int unsigned w; } o_t;
  localparam o_t Min = '{u: 1'b0, w: 3};
  function automatic o_t id(o_t o);
    id = o;
  endfunction
  function automatic int unsigned f(int unsigned a, o_t o);
    f = a + o.w;
  endfunction
  localparam int unsigned R = f(2, id(Min));
endpackage
module dut (output logic [7:0] o);
  assign o = 8'd0;
endmodule
