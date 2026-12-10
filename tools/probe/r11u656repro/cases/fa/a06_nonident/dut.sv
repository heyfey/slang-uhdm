package p;
  function automatic int f(bit [31:0] n);
    int r;
    r = 0;
    for (int i = 31; i >= 0; --i) begin
      if (n[i]) begin
        r = i;
        break;
      end
    end
    return r;
  endfunction
  function automatic int g(int x);
    return f(f(x / 8) + 1);
  endfunction
endpackage
module top;
  import p::*;
  logic [7:0] v;
endmodule
