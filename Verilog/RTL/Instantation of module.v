module top_module (input x, input y, output z);
    wire q1,q2,q3,q4,q5,q6;
    mt2015_q4a u1(
        .x(x),
        .y(y),
        .z(q1)
    );
    mt2015_q4b u2(
        .x(x),
        .y(y),
        .z(q2)
    );
    mt2015_q4a u3(
        .x(x),
        .y(y),
        .z(q3)
    );
    mt2015_q4b u4(
        .x(x),
        .y(y),
        .z(q4)
    );
        assign q5=q1|q2;
    assign q6=q3&q4;
    assign z=q5^q6;

endmodule
module mt2015_q4a(
    input x,
    input y,
    output z);
    assign z=(x^y)&x;
endmodule
module mt2015_q4b(
    input x,
    input y,
    output z);
    assign z=~(x^y);
endmodule
