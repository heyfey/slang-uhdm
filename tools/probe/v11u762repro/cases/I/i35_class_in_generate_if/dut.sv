module top;
  if (1) begin : gi
    class zbase;
      typedef int unsigned td_t;
    endclass
    class ader extends zbase;
      function td_t get();
      endfunction
    endclass
    ader h;
    initial h = new;
  end
endmodule
