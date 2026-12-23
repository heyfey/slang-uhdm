module top #(parameter int NB = 2) (input logic [1:0] din, output logic dout);
  if (NB > 1) begin : gb
    function automatic logic red(input logic vv [NB]);
      return vv[0] ^ vv[1];
    endfunction
    logic aa [NB];
    assign aa[0] = din[0];
    assign aa[1] = din[1];
    assign dout = red(aa);
  end
endmodule
