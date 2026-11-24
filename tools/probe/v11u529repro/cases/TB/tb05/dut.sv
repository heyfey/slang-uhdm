module top(input logic sel, input logic [1:0] k, output logic [3:0] o);
  typedef logic [3:0] nib_t [4];
  function automatic logic [3:0] f(input logic s, input logic [1:0] kk);
    nib_t n [2];
    for (int i = 0; i < 4; i++) begin n[0][i] = 4'(i); n[1][i] = 4'(i + 8); end
    return n[s][kk];
  endfunction
  assign o = f(sel, k);
endmodule
