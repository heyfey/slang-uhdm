module top #(parameter int unsigned R = 2) (input logic [31:0] d, output logic [31:0] o);
  function automatic logic [31:0] f(input logic [31:0] x);
    logic [31:0] r;
    begin : b
      int unsigned p [R];
      for (int i = 0; i < R; i++) p[i] = x + i;
      r = p[0] ^ p[1];
    end
    return r;
  endfunction
  assign o = f(d);
endmodule
