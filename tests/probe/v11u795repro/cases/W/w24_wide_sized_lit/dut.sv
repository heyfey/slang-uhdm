module top(output logic [7:0] o);
  function automatic logic [7:0] pick(int k);
    if (k > 1) return 16'd7;
    return 8'd5;
  endfunction
  assign o = pick(2);
endmodule
