typedef enum logic [1:0] { A, B, C } e_t;
module dut(output logic [7:0] y);
  function automatic e_t f(input int x);
    return x == 3 ? C : A;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
