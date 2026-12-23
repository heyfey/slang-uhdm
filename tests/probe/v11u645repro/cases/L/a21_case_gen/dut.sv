module top(output logic [3:0] o);
  let A = 1;
  case (1)
    1: begin : g
      assign o = A;
    end
  endcase
endmodule
