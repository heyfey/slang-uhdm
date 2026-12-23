module top #(parameter int N = 3)(output logic [N-1:0] o);
  function automatic logic [N-1:0] fl(input logic [N-1:0] a);
    logic [N-1:0] v;
    v = a;
    return v;
  endfunction
  assign o = fl('1);
endmodule
