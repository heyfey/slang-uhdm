module child #(parameter int N = 3) (output logic [15:0] o);
  function automatic bit [1:0][15:0] mk(int n);
    bit [1:0][15:0] l;
    l = '0;
    l[0] = 16'(n * n);
    return l;
  endfunction
  localparam bit [1:0][15:0] P = mk(N);
  assign o = P[0];
endmodule
module dut (output logic [31:0] o);
  child u1 (.o(o[15:0]));
  child #(.N(7)) u2 (.o(o[31:16]));
endmodule
