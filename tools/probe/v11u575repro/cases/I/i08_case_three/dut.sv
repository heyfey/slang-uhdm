module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    case (N)
      1: r = 5;
      4: r = 6;
      default: r = 7;
    endcase
    return r;
  endfunction
  localparam int Q = f(2);
  logic [Q:0] o;
endmodule
module top;
  m #(.N(4)) u1();
  m #(.N(9)) u2();
  m #(.N(1)) u3();
endmodule
