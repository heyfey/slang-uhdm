module top(output logic [31:0] y [3]);
  function automatic int f(input int a, input int b);
    return a - b;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    if (i == 1) begin : h
      assign y[i] = f(1, 3);
    end
  end
endmodule
