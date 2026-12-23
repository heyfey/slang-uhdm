module dut (output logic [7:0] o);
  if (1) begin : g
    function automatic logic [7:0] f();
      return 8'd5;
    endfunction
    assign o = f();
  end
endmodule
