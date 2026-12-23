module top(output int o);
  typedef struct packed { logic [7:0] a; } s_t;
  localparam s_t SP = '{a: 8'd3};
  function automatic int fm();
    int la [SP.a:0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fm();
endmodule
