typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;

module m (input bk_t x, input int k, output logic [5:0] y);
  function automatic logic [5:0] get(input bk_t b, input int j);
    return b.ent[j+1].lo[5:0];
  endfunction
  assign y = get(x, k);
endmodule
module dut (input bk_t x, input int k, output logic [5:0] y);
  m u (.*);
endmodule
