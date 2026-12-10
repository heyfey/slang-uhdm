module top;
  typedef enum {A0, A1, A2} k_t;
  task automatic t;
    k_t v[2] = '{A2, A1};
  endtask
endmodule
