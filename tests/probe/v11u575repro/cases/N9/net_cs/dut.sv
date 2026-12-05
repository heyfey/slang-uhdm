module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    int t;
    case (N)
      4: r = 5;
      default: r = 7;
    endcase
    t = 9;
    return r;
  endfunction
  wire [f(2):0] w;
  assign w = '0;
endmodule
module top;
  m #(.N(4)) u();
endmodule
