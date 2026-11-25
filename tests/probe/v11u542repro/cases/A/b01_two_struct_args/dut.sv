package p;
  typedef struct packed { bit u; int unsigned w; } o_t;
  localparam o_t Min = '{u: 1'b0, w: 3};
  localparam o_t Max = '{u: 1'b1, w: 9};
  function automatic int unsigned f(o_t a, o_t b);
    f = a.w + b.w;
  endfunction
  localparam int unsigned R = f(Min, Max);
endpackage
module dut (output logic [7:0] o);
  assign o = 8'd0;
endmodule
