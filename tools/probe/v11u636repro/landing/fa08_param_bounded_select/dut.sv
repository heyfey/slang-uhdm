module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top #(parameter int W = 4) (input logic [7:0] a, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  child u(.i(inc(a[W-1:0])), .o(y));
endmodule
