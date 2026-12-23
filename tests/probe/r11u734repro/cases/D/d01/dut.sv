module top #(parameter bit E = 1'b0) (output logic [31:0] o);
  if (E) begin : g_a
    assign o = '0;
  end else begin : g_b
    export "DPI-C" function f;
    function automatic int f(output bit [7:0] val);
      return 0;
    endfunction
    assign o = '1;
  end
endmodule
