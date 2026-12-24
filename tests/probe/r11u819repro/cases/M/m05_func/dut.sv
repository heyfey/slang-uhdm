module top (output logic [31:0] o);
  function automatic logic [31:0] f();
    return 4'd1 << 3;
  endfunction
  if (1) begin : g
    logic [31:0] v;
    assign v = f();
  end
endmodule
