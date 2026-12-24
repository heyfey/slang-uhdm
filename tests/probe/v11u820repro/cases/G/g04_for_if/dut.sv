module top (output logic [31:0] o [3]);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    if (1) begin : h
      assign o[i] = f(1);
    end
  end
endmodule
