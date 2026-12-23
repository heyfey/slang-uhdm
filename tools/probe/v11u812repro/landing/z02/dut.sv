package tp;
  localparam bit [2:0][1:0] P0 = {2'b11, 2'b01, 2'b10};
  localparam bit [2:0][1:0] P1 = {2'b00, 2'b11, 2'b11};
endpackage
module cell_m import tp::*; #(parameter bit [2:0][1:0] t_p = P0, parameter int n_p = 2)
  (output logic [2:0][1:0] q);
  for (genvar r = 0; r < 3; r++) begin : row
    for (genvar c = 0; c < n_p; c++) begin : col
      localparam sum_lp = t_p[r][c] + t_p[r][1-c];
      if (sum_lp == 0) begin : z
        assign q[r][c] = 1'b0;
      end else begin : nz
        localparam d_lp = t_p[r] - t_p[2-r];
        assign q[r][c] = d_lp[0];
      end
    end
  end
endmodule
module wrap import tp::*; #(parameter bit [2:0][1:0] t_p = P1) (output logic [2:0][1:0] q);
  cell_m #(.t_p(t_p)) u (.q(q));
endmodule
module y02 import tp::*; (output logic [2:0][1:0] q0, q1, q2);
  wrap w0 (.q(q0));
  wrap #(.t_p(P0)) w1 (.q(q1));
  cell_m w2 (.q(q2));
endmodule
