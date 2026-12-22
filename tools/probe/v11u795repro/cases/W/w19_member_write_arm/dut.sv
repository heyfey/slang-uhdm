module top(output int o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic int pick(int k);
    s_t s;
    int r;
    r = 6;
    if (k > 1) begin
      s.a = 4'd2;
      r = 4;
    end
    return r;
  endfunction
  assign o = pick(2);
endmodule
