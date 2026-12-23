module top(output logic signed [7:0] o);
  function automatic logic signed [7:0] pick(int k);
    if (k > 1) return 8'sd3;
    return 8'sd5;
  endfunction
  assign o = pick(2);
endmodule
