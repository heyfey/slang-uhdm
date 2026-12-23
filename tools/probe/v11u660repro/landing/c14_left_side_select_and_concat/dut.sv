module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  logic [15:0] hi, lo;
  assign o[7:0] = f(1);
  assign o[31:8] = '0;
  assign {hi, lo} = f(2);
endmodule
