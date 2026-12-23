module ip #(parameter logic [7:0] A = 8'h11) (output logic [15:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  function automatic s_t f();
    s_t r;
    r = '{a: A, b: 8'h2};
    return r;
  endfunction
  assign o = f();
endmodule
module top (output logic [15:0] o);
  ip #(.A(8'h81)) u (.o);
endmodule
