module dut (input logic [3:0] x, output logic [3:0] o);
  typedef enum logic [1:0] { A, B, C } e_t;
  function automatic logic [3:0] f(input logic [3:0] a);
    e_t [1:0] t [2];
    t[0] = a;
    t[1] = ~a;
    return t[0] ^ t[1];
  endfunction
  assign o = f(x);
endmodule
