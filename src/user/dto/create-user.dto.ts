import { IsEmail, IsString, MinLength, IsEnum, IsNotEmpty } from "class-validator";
import { Role } from "@prisma/client";

export class CreateUserDto {
    @IsEmail({}, { message: 'Email inválido' })
    @IsNotEmpty({ message: 'Email é obrigatório' })
    email: string;

    @IsString()
    @MinLength(6, { message: 'A senha deve ter pelo menos 6 caracteres' })
    @IsNotEmpty({ message: 'Senha é obrigatória' })
    password: string;

    @IsString()
    name: string;

    @IsEnum(Role, { message: 'A role deve ser ADMIN ou USER' })
    role?: Role;
}
