module top (output logic [31:0] o [3]);
  function automatic integer f(integer v);
    if (v == 1) return 1;
    else return 2;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(1);
  end
endmodule
