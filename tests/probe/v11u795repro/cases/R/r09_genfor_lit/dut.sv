module top(output logic [7:0] o [3]);
  function automatic logic [7:0] pick(int k);
    if (k > 1) return 8'd7;
    return 8'd5;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : gl
    assign o[i] = pick(2);
  end
endmodule
