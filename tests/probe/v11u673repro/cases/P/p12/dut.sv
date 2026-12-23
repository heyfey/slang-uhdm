module top(output int r [3]);
  typedef logic [3:0] n_t;
  for (genvar i = 0; i < 3; i++) begin : g
    typedef logic [i:0] w_t;
    initial begin
      r[i] = 0;
      if (type(n_t) == type(logic [3:0])) r[i] = 1;
      case (type(n_t))
        type(logic [3:0]): r[i] = 2;
        default: ;
      endcase
    end
  end
endmodule
