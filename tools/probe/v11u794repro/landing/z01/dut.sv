module sub(input a, input b, output c);
endmodule
module leaf #(parameter int N = 2) (input x, output y);
  for (genvar i = 0; i < N; i++) begin : gl
    wire d;
    sub u(.a(x), .b(li), .c(lo));
    and g1(ga, x, li);
    if (i == 0) begin : inner
      sub v(.a(lo), .b(nn), .c(d));
    end
  end
endmodule
module top(input p, input q, output r);
  wire w0;
  sub m0(.a(p), .b(pre), .c(w0));
  if (1) begin : g
    wire w1;
    sub u0(.a(pre), .b(gn0), .c(gm0));
    assign ga0 = gn0;
    sub u1(.a(gm0), .b(w1), .c(gn1));
    begin : nb
      sub u2(.a(gn1), .b(post), .c(nn2));
    end
    sub ua[1:0](.a(arr_a), .b(q), .c(arr_c));
  end else begin : h
    sub u3(.a(p), .b(q), .c(never));
  end
  case (2)
    2: begin : cs
      sub u4(.a(cs_a), .b(cs_a), .c(cs_c));
      or g2(cs_o, cs_a, p);
    end
    default: begin : cd
      sub u5(.a(p), .b(q), .c(cd_c));
    end
  endcase
  sub m1(.a(post), .b(q), .c(r));
  leaf #(3) lf(.x(p), .y(lfy));
endmodule
