module top (output logic [31:0] o [3]);
  function automatic bit [7:0] f(int a);
    return a == 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam logic signed [3:0] H = f(i);
    assign o[i] = H;
  end
endmodule
