package p;
  function automatic int f(bit [31:0] n);
    int result;
    result = 0;
    for (int i = 31; i >= 0; --i) begin
      if (n[i]) begin
        result = i;
        break;
      end
    end
    return result;
  endfunction
  function automatic int g(int x);
    if (x >= 2) begin
      return f(x - 1) + 1;
    end
    else begin
      return 1;
    end
  endfunction
endpackage
module top;
  localparam int W = p::g(5);
  logic [W:0] v;
endmodule
