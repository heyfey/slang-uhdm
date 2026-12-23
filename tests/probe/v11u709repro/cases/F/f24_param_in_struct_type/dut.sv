package pk;
  function automatic int unsigned f(input int unsigned n);
    return 32'd3;
  endfunction
endpackage
module dut (output logic [2:0] s);
  localparam int unsigned W = pk::f(0);
  typedef struct packed { logic [W-1:0] a; } s_t;
  s_t v;
  assign v.a = '1;
  assign s = v.a;
endmodule
