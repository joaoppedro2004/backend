import { Entity, PrimaryGeneratedColumn, Column, ManyToOne } from "typeorm";

@Entity()
export class Estudante {
    @PrimaryGeneratedColumn()
    id: number;

    @Column()
    nome: string;

    @Column({ unique: true })
    matricula: string;

    @Column()
    curso: string;

    @Column()
    status: string;
}

@Entity()
export class Fatura {
    @PrimaryGeneratedColumn()
    id: number;

    @ManyToOne(() => Estudante)
    estudante: Estudante;

    @Column("decimal", { precision: 10, scale: 2 })
    valor: number;

    @Column()
    vencimento: Date;

    @Column()
    status_pagamento: string;
}

@Entity()
export class Pagamento {
    @PrimaryGeneratedColumn()
    id: number;

    @ManyToOne(() => Fatura)
    fatura: Fatura;

    @Column()
    metodo: string; // PIX, Boleto, Cartão

    @Column({ type: "timestamp", default: () => "CURRENT_TIMESTAMP" })
    data: Date;

    @Column()
    status: string;
}

@Entity()
export class Bolsa {
    @PrimaryGeneratedColumn()
    id: number;

    @ManyToOne(() => Estudante)
    estudante: Estudante;

    @Column()
    tipo: string;

    @Column()
    percentual: number;
}
