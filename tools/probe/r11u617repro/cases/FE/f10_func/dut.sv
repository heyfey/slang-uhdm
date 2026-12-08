module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  function automatic logic red(input logic [N-1:0] v);
    red = 1'b0;
    foreach (v[i]) red |= v[i];
  endfunction
  assign o = red(s);
endmodule
