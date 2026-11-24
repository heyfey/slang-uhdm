package tbl_pkg;
  localparam logic [1:0][1:0][15:0] T2 = {16'd3, 16'd5, 16'd6, 16'd7};
endpackage
module top (output logic [15:0] z);
  localparam int unsigned K = tbl_pkg::T2[0][1];
  function automatic logic [15:0] get();
    return K;
  endfunction
  assign z = get();
endmodule
